--[[

███████╗████████╗██╗░░░██╗██╗░░██╗  ░██████╗████████╗░█████╗░██████╗░███████╗
██╔════╝╚══██╔══╝██║░░░██║╚██╗██╔╝  ██╔════╝╚══██╔══╝██╔══██╗██╔══██╗██╔════╝
█████╗░░░░░██║░░░╚██╗░██╔╝░╚███╔╝░  ╚█████╗░░░░██║░░░██║░░██║██████╔╝█████╗░░
██╔══╝░░░░░██║░░░░╚████╔╝░░██╔██╗░  ░╚═══██╗░░░██║░░░██║░░██║██╔══██╗██╔══╝░░
███████╗░░░██║░░░░░╚██╔╝░░██╔╝╚██╗  ██████╔╝░░░██║░░░╚█████╔╝██║░░██║███████╗
╚══════╝░░░╚═╝░░░░░░╚═╝░░░╚═╝░░╚═╝  ╚═════╝░░░░╚═╝░░░░╚════╝░╚═╝░░╚═╝╚══════╝
]]

configLicense = {
    ["User"] = "930676218775363626",
    ["Key"] = "c004ea03c7c8cbbcbfc147318722dc9c",
    }


Config = {

['general_etvx'] = {
    ['etvx_colorserver'] = '0723d0 '; -- Color de tu server
    ['etvx_video'] = 'rNwzhGclLaw'; -- Código del video (watch code).
    ['etvx_videoname'] = 'RONNY GTA - POR EL RESPETO'; -- Nombre del Video 
    ['etvx_linkdiscord'] = 'https://discord.gg/DMaDCfkaHb';
    ['etvx_linkyoutube'] = 'https://youtu.be/yyP3LqQL9E8';
    ['etvx_linktiktok'] = 'https://discord.gg/DMaDCfkaHb';
    ['etvx_textcopyright'] = 'LEGACY RP';
};


['etvx_messages'] = {
    ['message1'] = 'Copiaste el Link del Tik Tok de Nuestra Ciudad';
    ['message2'] = 'Copiaste el Link del Discord de Nuestra Ciudad';
    ['message3'] = 'Copiaste el Link del Youtube de Nuestra Ciudad';
    ['message4'] = 'Ingrese el usuario que desea iniciar sesión';
    ['message5'] = 'Ingrese la contraseña de la cuenta.';
    ['message6'] = 'Ingresa el usuario que deseas registrar.';
    ['message7'] = 'Ingrese la contraseña de la cuenta.';
    ['message8'] = 'Las contraseñas no coinciden.';
    ['message9'] = 'Ingrese la contraseña para cambiar.';
    ['message10'] = 'Complete todos los campos.';
    ['message11'] = 'Contraseña incorrecta.';
    ['message12'] = 'No tienes ninguna cuenta registrada.';
    ['message13'] = 'Contraseña alterada con éxito.';
    ['message14'] = 'No se pudo cambiar la contraseña.';
    ['message15'] = 'No tienes permiso para cambiar la contraseña de esta cuenta.';
    ['message16'] = 'Cuenta creada con éxito.';
    ['message17'] = 'La cuenta ya existe.';
    ['message18'] = 'Has alcanzado el límite de cuentas vinculadas a esta serial.';
    ['message19'] = 'Has iniciado sesión correctamente, Bienvenid@';

};

['etvx_infos'] = {
    ['Infobox'] = 'cdev:notify';
    ['MaximodeCuentas'] = 3;
};

}

notifyS = function(player, message, type)
    exports['etvx_dxmessages']:addNotification(player, message, type)
end

notifyC = function(message, type)
    exports['etvx_dxmessages']:addNotification(message, type)
end