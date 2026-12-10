import DkLaw.Basic

namespace DkLaw.D.B19400002705
open DkLaw

def law : Law :=
  ⟨"B19400002705", "/eli/lta/1940/27", "BEKH",
   "Bekendtgørelse om Notering og Deponering af Massegældsbreve tilhørende Legater, Pengefideikommisser, Stiftelser og andre Institutioner, hvis Midler er undergivet offentligt Tilsyn.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19400002705
