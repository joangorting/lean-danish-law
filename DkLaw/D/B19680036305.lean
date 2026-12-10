import DkLaw.Basic

namespace DkLaw.D.B19680036305
open DkLaw

def law : Law :=
  ⟨"B19680036305", "/eli/lta/1968/363", "BEKH",
   "Bekendtgørelse vedrørende loven om Arbejdsmarkedets Tillægspension. (Anvendelse af personnumre ved registrering af lønmodtagere).", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19680036305
