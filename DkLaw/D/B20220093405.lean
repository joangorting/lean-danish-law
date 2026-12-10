import DkLaw.Basic

namespace DkLaw.D.B20220093405
open DkLaw

def law : Law :=
  ⟨"B20220093405", "/eli/lta/2022/934", "BEKH",
   "Bekendtgørelse om undtagelse af geologisk lagring af CO2 under havbunden og transport af CO2 til geologisk lagring under havbunden fra forbuddene i lov om beskyttelse af havmiljøet mod dumpning og tra", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220093405
