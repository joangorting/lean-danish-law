import DkLaw.Basic

namespace DkLaw.D.B20050046305
open DkLaw

def law : Law :=
  ⟨"B20050046305", "/eli/lta/2005/463", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anerkendelse af udenlandske beviser til tjeneste i handelsskibe (Anerkendelsesbeviser)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050046305
