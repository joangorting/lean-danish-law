import DkLaw.Basic

namespace DkLaw.D.B19120020205
open DkLaw

def law : Law :=
  ⟨"B19120020205", "/eli/lta/1912/202", "BEKH",
   "Bekendtgørelse angaaende Afskaffelse af det ved kongelig Resolution af 3die Maj 1887 fastsatte provsteløfte og Autorisation af en ændring i Ritualet for Provsteindsættelse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19120020205
