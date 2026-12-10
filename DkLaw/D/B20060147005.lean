import DkLaw.Basic

namespace DkLaw.D.B20060147005
open DkLaw

def law : Law :=
  ⟨"B20060147005", "/eli/lta/2006/1470", "BEKH",
   "Bekendtgørelse for Grønland om hvilke fysiske og juridiske personer der kan udføre tjenesteydelser i forbindelse med værdipapirhandel på erhvervsmæssigt grundlag uden tilladelse efter anordning om ikr", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060147005
