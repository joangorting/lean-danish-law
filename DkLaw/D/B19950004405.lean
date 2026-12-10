import DkLaw.Basic

namespace DkLaw.D.B19950004405
open DkLaw

def law : Law :=
  ⟨"B19950004405", "/eli/lta/1995/44", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om overførsel af filialer af udenlandske anpartsselskaber fra handelsregistrene til aktieselskabs-registret", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950004405
