#include "textures.inc" 

background { rgb 0.5 }              

global_settings 
{
    assumed_gamma 1
    max_trace_level 20
    radiosity 
    {
    
    }
    photons { spacing 0.02 }
}                                   
        


#declare ABrown_Agate = texture 
{ 
    pigment { Brown_Agate } 
    normal { bumps 0.5 scale 0.015}
    finish { phong 1} 
    scale 0.25 
} 



camera 
{
    location vnormalize(<-6, 8, -9>)*100
    look_at <-20, 10, 0>
    right x*image_width/image_height
    angle 55
    rotate <0, 20, 0>
}

light_source 
{ 
    <35, 35, 15> 
    rgb 1
    area_light <1, 0, 0>, <0, 0, 1>, 6, 6
    orient
    circular
    area_illumination on
    fade_distance 50
    fade_power 0.1
}

plane 
{ 
    y, 0 
     
    texture 
    {
        ABrown_Agate
    } 
}
  
 
  
// aqua box
box 
{ 
    -0.5, 0.5
    scale <25, 10, 5>
    rotate <110, 90, 0>
    translate <10, 15, 7> 
    texture 
    {
        pigment { rgbt 1 }
        normal 
        {
            bozo
            scale 1
            turbulence 0.5
            bump_size 2
        }
        finish 
        { 
            specular 0.2 
            roughness 0.2
            reflection { 0, 1 fresnel on } 
            conserve_energy 
        }
    }
    interior 
    { 
        ior 1.33
        fade_color srgb <223,248,255>/255
        fade_power 1001
        fade_distance 2
    }
    photons 
    {
        target
        refraction on
        reflection on
        collect    on
    }
}

         
box 
{ 
    -0.5, 0.5
    scale <10, 25, 5>
    rotate <110, 90, 0>
    translate <10 + 5*sin(clock*2*pi), 15, 7>
    texture 
    {
        pigment { rgbt 1 }
        normal 
        {
            bozo
            scale 1
            turbulence 0.5
            bump_size 2
        }
        finish 
        { 
            specular 0.2 
            roughness 0.2
            reflection { 0, 1 fresnel on } 
            conserve_energy 
        }
    }
    interior 
    { 
        ior 1.33
        fade_color srgb <255,248,223>/255
        fade_power 1001
        fade_distance 2
    }
    photons 
    {
        target
        refraction on
        reflection on
        collect    on
    }
}

      