import DkLaw.Basic

namespace DkLaw.D.B20060005605
open DkLaw

def law : Law :=
  ⟨"B20060005605", "/eli/lta/2006/56", "BEKH",
   "Bekendtgørelse om anvendelse af lov om visse personalemæssige spørgsmål i forbindelse med de færøske myndigheders overtagelse af sager og sagsområder på sagsområdet sikkerhed til søs", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060005605
