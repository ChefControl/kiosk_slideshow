# Installation for Anthias on Raspberry Pi Zero w

## Known issues

Currently there is an open bug in the official version that cause Anthias to crash

Tmp fix: https://github.com/Screenly/Anthias/issues/1666


## Installation steps:
1. Open Raspberry Pi Imager
2. Select 'RASPBERRY LITE OS'
3. Select SD Card storage
4. Go to 'advance options'
5. Set the following setting:
    Set hostname: V
        Hostname: slideshow
    Enable SSH: V
        Use Password authentication
    Set username and password: V
        user: pi
        password: reducted - see password manager
    Configure Wireless LAN:
        SSID: reducted - set your home wifi SSID
        Password: reducted - set your home wifi SSID
        Wireless LAN country: reducted - your country code

6. Login to slideshow using SSH

7. Transfer all the files from this repository to /home/pi

8. Run the installation script by typing:

    ```
    bash install-anthias.sh
    ```

9. Reboot system if required

10. Anthias should now be up and running