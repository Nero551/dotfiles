local M = {}

local LETTERS = {
	"a",
	"s",
	"d",
	"f",
	"g",
	"h",
	"j",
	"k",
	"l",
	"q",
	"w",
	"e",
	"r",
	"t",
	"y",
	"u",
	"i",
	"o",
	"p",
	"z",
	"x",
	"c",
	"v",
	"b",
	"n",
	"m",
}

local function notify(title, content, level)
	ya.notify({
		title = title,
		content = content,
		level = level or "info",
		timeout = 5,
	})
end

local function command(program, args)
	local output, err = Command(program):arg(args):output()
	if err then
		return nil, tostring(err)
	end
	if not output then
		return nil, "No output from " .. program
	end
	if not output.status.success then
		local message = output.stderr ~= "" and output.stderr
			or (program .. " exited with code " .. tostring(output.status.code))
		return nil, message:gsub("%s+$", "")
	end
	return output.stdout
end

local function gvfs_path(uri)
	local runtime = os.getenv("XDG_RUNTIME_DIR")
	if not runtime or runtime == "" then
		return nil
	end

	local host = uri:gsub("^mtp://", ""):gsub("/+$", "")
	if host == "" then
		return nil
	end

	return runtime .. "/gvfs/mtp:host=" .. host
end

local function get_devices()
	local text, err = command("gio", { "mount", "-li" })
	if not text then
		return nil, err
	end

	local devices = {}
	local mounted_uris = {}

	for line in text:gmatch("[^\r\n]+") do
		local name = line:match("^Volume%(%d+%):%s*(.*)$")
		if name then
			devices[#devices + 1] = { name = name }
		end

		local uri = line:match("^%s*activation_root=(mtp://%S+)")
		if uri and devices[#devices] then
			devices[#devices].uri = uri
		end

		local mount_uri = line:match("^Mount%(%d+%):.-%-%>%s*(mtp://%S+)")
		if mount_uri then
			mounted_uris[mount_uri] = true
		end
	end

	local mtp = {}
	for _, device in ipairs(devices) do
		if device.uri and device.uri:match("^mtp://") then
			device.mounted = mounted_uris[device.uri] == true
			device.path = gvfs_path(device.uri)
			mtp[#mtp + 1] = device
		end
	end

	return mtp
end

local function path_exists(path)
	if not path then
		return false
	end
	local status = Command("test"):arg({ "-d", path }):status()
	return status ~= nil and status.success
end

local function wait_for_path(path, should_exist)
	for _ = 1, 50 do
		if path_exists(path) == should_exist then
			return true
		end
		ya.sleep(0.2)
	end
	return false
end

local function choose_device(devices, title)
	if #devices == 0 then
		notify("MTP", "No matching MTP devices found.", "warn")
		return nil
	end

	local candidates = {}
	local limit = math.min(#devices, #LETTERS)
	for i = 1, limit do
		local device = devices[i]
		local state = device.mounted and "[mounted]" or "[not mounted]"
		candidates[#candidates + 1] = {
			on = LETTERS[i],
			desc = device.name .. "  " .. state,
		}
	end

	if #devices > #LETTERS then
		notify("MTP", "More than 26 devices detected; showing the first 26.", "warn")
	end

	local selected = ya.which({ cands = candidates, silent = false })
	return selected and devices[selected] or nil
end

local function refresh_mounts()
	-- Re-entering the selected GVFS path is handled by the jump action.
	-- Refresh the current manager view after a mount-state change.
	ya.emit("refresh")
end

local function mount()
	local devices, err = get_devices()
	if not devices then
		return notify("MTP mount failed", err, "error")
	end

	local device = choose_device(devices, "Mount MTP device")
	if not device then
		return
	end

	if device.mounted and path_exists(device.path) then
		notify("MTP", device.name .. " is already mounted.")
		return
	end

	local _, mount_err = command("gio", { "mount", device.uri })
	if mount_err then
		-- GVFS can report "already mounted" while the mount is still becoming
		-- visible. Continue to the path wait before treating it as a failure.
		if not mount_err:lower():find("already mounted", 1, true) then
			return notify("MTP mount failed", mount_err, "error")
		end
	end

	if not wait_for_path(device.path, true) then
		return notify(
			"MTP mount",
			"GVFS accepted the request, but the phone folder did not appear: " .. tostring(device.path),
			"error"
		)
	end

	refresh_mounts()
	notify("MTP", device.name .. " mounted successfully.")
end

local function unmount()
	local devices, err = get_devices()
	if not devices then
		return notify("MTP unmount failed", err, "error")
	end

	local mounted = {}
	for _, device in ipairs(devices) do
		if device.mounted then
			mounted[#mounted + 1] = device
		end
	end

	local device = choose_device(mounted, "Unmount MTP device")
	if not device then
		return
	end

	local _, unmount_err = command("gio", { "mount", "-u", device.uri })
	if unmount_err then
		return notify("MTP unmount failed", unmount_err, "error")
	end

	wait_for_path(device.path, false)
	refresh_mounts()
	notify("MTP", device.name .. " unmounted.")
end

local function jump()
	local devices, err = get_devices()
	if not devices then
		return notify("MTP jump failed", err, "error")
	end

	local mounted = {}
	for _, device in ipairs(devices) do
		if device.mounted and path_exists(device.path) then
			mounted[#mounted + 1] = device
		end
	end

	local device = choose_device(mounted, "Jump to MTP device")
	if not device then
		return
	end

	ya.emit("cd", { device.path })
end

function M:entry(job)
	if ya.target_os() ~= "linux" then
		return notify("MTP", "This plugin currently supports Linux only.", "error")
	end

	local action = job.args[1] or "mount"
	if action == "mount" then
		mount()
	elseif action == "unmount" then
		unmount()
	elseif action == "jump" then
		jump()
	else
		notify("MTP", "Unknown action: " .. tostring(action) .. ". Use mount, unmount, or jump.", "error")
	end
end

return M
