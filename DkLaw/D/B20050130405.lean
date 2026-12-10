import DkLaw.Basic

namespace DkLaw.D.B20050130405
open DkLaw

def law : Law :=
  ⟨"B20050130405", "/eli/lta/2005/1304", "BEKH",
   "Bekendtgørelse om fremgangsmåden ved opgørelse af arbejdsfortjenesten for lønmodtagere, der gør tjeneste på skibe registreret i Dansk Internationalt Skibsregister, i forbindelse med beregning af hjælp", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050130405
