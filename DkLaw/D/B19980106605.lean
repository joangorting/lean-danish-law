import DkLaw.Basic

namespace DkLaw.D.B19980106605
open DkLaw

def law : Law :=
  ⟨"B19980106605", "/eli/lta/1998/1066", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om regler for lærerråd ved maskinmesterskoler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980106605
