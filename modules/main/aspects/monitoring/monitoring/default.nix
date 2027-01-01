{
  self,
  ...
}: {
  flake.nixosModules.monitoring = { pkgs, config, ... }:
  let
    user = config.preferences.user.name;
  in {

    imports = [ self.nixosModules.info ];

    environment.systemPackages = with pkgs; [
      # nixpkgs: Simple workload generator for POSIX systems
      stress # Perform stress tests on CPU
    ];

    home-manager.users.${user} = {
      home.packages = with pkgs; [

        # Monitoring
        # nixpkgs: Collection of demos and test programs for OpenGL and Mesa
        mesa-demos # OpenGL & Mesa tools (glxinfo, glxgears, etc.)
        # nixpkgs: Command-line benchmarking tool
        hyperfine # Command-line benchmarking tool
        # nixpkgs: Set of small useful utilities that use the proc filesystem (such as fuser, killall and pstree)
        psmisc # killall, pstree, etc.
        # nixpkgs: Tools for reading hardware sensors - maintained fork
        lm_sensors # Tools for reading hardware sensors
        # nixpkgs: Modern replacement for ps written in Rust
        procs # Rustified ps
        # nixpkgs: Logfile Navigator
        lnav # Logfile navigator
        # nixpkgs: Tool for monitoring the progress of data through a pipeline
        pv # Monitor progress using bars
        # nixpkgs: Task spooler - batch queue
        ts # Task spooler
      ];

      programs.btop = {
      enable = true;
      settings = {
      # color_theme = "";
       theme_background = false;
       truecolor = true;
       force_tty = false;
       presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
       vim_keys = true;
       rounded_corners = false;
       graph_symbol = "braille";
       graph_symbol_cpu = "default";
       graph_symbol_gpu = "default";
       graph_symbol_mem = "default";
       graph_symbol_net = "default";
       graph_symbol_proc = "default";
       shown_boxes = "cpu mem net proc";
       update_ms = 2000;
       proc_sorting = "cpu lazy";
       proc_reversed = false;
       proc_tree = true;
       proc_colors = true;
       proc_gradient = true;
       proc_per_core = true;
       proc_mem_bytes = true;
       proc_cpu_graphs = true;
       proc_info_smaps = true;
       proc_left = false;
       proc_filter_kernel = true;
       proc_aggregate = true;
       cpu_graph_upper = "Auto";
       cpu_graph_lower = "Auto";
       show_gpu_info = "Auto";
       cpu_invert_lower = true;
       cpu_single_graph = false;
       cpu_bottom = false;
       show_uptime = true;
       check_temp = true;
       cpu_sensor = "Auto";
       show_coretemp = true;
       cpu_core_map = "";
       temp_scale = "celsius";
       base_10_sizes = false;
       show_cpu_freq = true;
       clock_format = "%X";
       background_update = true;
       custom_cpu_name = "";
       disks_filter = "";
       mem_graphs = true;
       mem_below_net = false;
       zfs_arc_cached = true;
       show_swap = true;
       swap_disk = true;
       show_disks = true;
       only_physical = true;
       use_fstab = true;
       zfs_hide_datasets = false;
       disk_free_priv = false;
       show_io_stat = true;
       io_mode = false;
       io_graph_combined = false;
       io_graph_speeds = "";
       net_download = 100;
       net_upload = 100;
       net_auto = true;
       net_sync = true;
       net_iface = "";
       show_battery = true;
       selected_battery = "Auto";
       show_battery_watts = true;
       log_level = "WARNING";
       nvml_measure_pcie_speeds = true;
       gpu_mirror_graph = true;
       custom_gpu_name0 = "";
       custom_gpu_name1 = "";
       custom_gpu_name2 = "";
       custom_gpu_name3 = "";
       custom_gpu_name4 = "";
       custom_gpu_name5 = "";
     };
     };
    };
  };
 }
