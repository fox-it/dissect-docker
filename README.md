# Dissect docker
A docker image that contains all dissect tools

## Basic run command for the docker container
To get a basic dissect container, you can use the command below, where it drops you in a shell where you can run the `target-*` tooling:

```bash
$ docker run -it --rm\
    -v /mnt/to/images/:/mnt:ro\
    -v $PWD:/workspace\
    ghcr.io/fox-it/dissect:3.2

(3.0) user@<containerhash>:/workspace$ 
```

The command does the following:
- `docker run -it --rm`: Create an interactive docker container, and remove it once you are done with it.
- `-v /mnt/to/images/:/mnt:ro`: Mount a place on your system, prefferably where you have images you want to work with available, and mount them `read-only` inside `/mnt` of your container.
- `-v $PWD:/workspace` Mount your current directory inside `/workspace` of the container, and data you place there, will remain on your system.

Additionally, there is a method to immediately use the `target-*` tooling with docker from the command line:

```bash
docker run -it --rm\
    -v /mnt/to/images/:/mnt:ro\
    -v $PWD:/workspace\
    ghcr.io/fox-it/dissect:3.2\
    target-query -l
```

**Note:** Remember that the command runs inside a `docker` container. Meaning, all the commands should use paths known to the container.

## `target-mount`
`target-mount`  is a bit special among the tools, and requires some additional setup.
If you want to use it you have to add certain capabilities to the docker,
as `target-mount` uses the `/dev/fuse` device on a unix device to mount disk images.
And in some cases, you have to tweak `apparmor` a bit to allow it to function.
Keep this in mind, and keep your computer safe!

```bash
docker run -it --rm\
    -v /mnt/to/images/:/mnt:ro\
    -v $PWD:/workspace\
    --cap-add SYS_ADMIN\
    --device /dev/fuse\
    --security_opt apparmor:unconfined\
    ghcr.io/fox-it/dissect:3.2
```
