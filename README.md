ergo-oci
-------------------------------------------------------------------------------
An OCI image of Ergo that does NOT do the bullshit
(subjective statement for our usecase) that the upstream image does.

Namely, the differences are:
- NO default configuration is enabled, albeit one is provided as an example.
- NO /ircd and/or /ircd-bin is used. Configuration is specified by the
  `--conf` flag passed to the application.
- NO assumptions about paths. The configuration is what dictates the paths.
- NO entrypoint or `CMD` is provided. Start `/usr/bin/ergo` explicitly.

# Licensing / Attribution

This image uses snippets of code distributed by the original Ergo project under
the MIT license. Additionally, the software packaged itself is licensed under
the MIT license.
