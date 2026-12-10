import DkLaw.Basic

namespace DkLaw.D.B20030079605
open DkLaw

def law : Law :=
  ⟨"B20030079605", "/eli/lta/2003/796", "BEKH",
   "Bekendtgørelse om ophævelse af 4 måletekniske direktiver inden for metrologi udstedt i henhold til lov om erhvervsfremme", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030079605
