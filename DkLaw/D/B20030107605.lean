import DkLaw.Basic

namespace DkLaw.D.B20030107605
open DkLaw

def law : Law :=
  ⟨"B20030107605", "/eli/lta/2003/1076", "BEKH",
   "Bekendtgørelse om anvendelse af aftale af 4. juni 2002 mellem De Forenede Nationer og Kongeriget Danmark om fuldbyrdelse af strafferetlige retsfølger pålagt af det internationale tribunal til pådømmel", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030107605
