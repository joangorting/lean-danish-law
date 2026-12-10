import DkLaw.Basic

namespace DkLaw.D.B19891001805
open DkLaw

def law : Law :=
  ⟨"B19891001805", "/eli/retsinfo/1989/10018", "BEKH",
   "Bekendtgørelse MT nr. 8-89 af 19. december 1989 om ophævelse af bekendtgørelser om indeksregulering af entreprisesummer (* 1)", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19891001805
