//essa funcao é pra fazer os ghosts no dash

function dash_trail(_startX, _endX) { 
    var dist = abs(_endX - _startX); 
    if dist < 1 {exit} //pq senao dar dash colado na parede cria um ghost

    // valor absoluto pq tem que dar dash pra esquerda tbm
	    var count =  max(2, ceil(dist / (abs(sprite_width) * 0.5)))	//minimo 1 pq senao da erro

    for (var i = 0; i < count; i++) {
        var t = i / (count - 1);   //isso da 0 no inicio ee 1 no fim
		//t é tempo
        var ghost = instance_create_layer(lerp(_startX, _endX, t), y, "Instances", obj_playerGhost);
        ghost.sprite_index = sprite_index;
        ghost.image_index  = image_index;			//essas coisas fazem o ghost copiar a  aparencioa do player
        ghost.image_xscale = image_xscale;
        ghost.image_yscale = image_yscale;
        ghost.image_alpha  = lerp(0, 1, t);   // isso ajusta o quao opaco os ghosts é no inicio e no fim
    }
}

//Isoo foi confuso pra krl fazer

function dash_trail_y(_startY, _endY) { 
    var dist = abs(_endY - _startY); 
    if dist < 1 {exit} //pq senao dar dash colado na parede cria um ghost

    // valor absoluto pq tem que dar dash pra esquerda tbm
	var count = max(2, ceil(dist / (abs(sprite_height) * 0.5)))

    for (var i = 0; i < count; i++) {
        var t = i / (count - 1);   //isso da 0 no inicio ee 1 no fim
		//t é tempo
        var ghost = instance_create_layer(x, lerp(_startY, _endY, t), "Instances", obj_playerGhost);
        ghost.sprite_index = sprite_index;
        ghost.image_index  = image_index;			//essas coisas fazem o ghost copiar a  aparencioa do player
        ghost.image_xscale = image_xscale;
        ghost.image_yscale = image_yscale;
        ghost.image_alpha  = lerp(0, 1, t);   // isso ajusta o quao opaco os ghosts é no inicio e no fim
    }
}
// fds copia o x mesmo nao quero arriscar estragar minha obra prima

