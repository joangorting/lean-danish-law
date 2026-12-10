import DkLaw.Basic

namespace DkLaw.D.B19980004305
open DkLaw

def law : Law :=
  ⟨"B19980004305", "/eli/lta/1998/43", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om transport af kød m.m. til forbrug her i landet samt om indretning og renholdelse af transportmidler til sådan transport", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980004305
