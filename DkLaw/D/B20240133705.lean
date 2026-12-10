import DkLaw.Basic

namespace DkLaw.D.B20240133705
open DkLaw

def law : Law :=
  ⟨"B20240133705", "/eli/lta/2024/1337", "BEKH",
   "Bekendtgørelse om procedurer for afgørelse om, hvorvidt der foreligger en miljøskade eller en overhængende fare for en miljøskade på beskyttede arter og naturtyper for så vidt angår anlæg af kystbesky", "Miljøskadebekendtgørelsen efter kystbeskyttelsesloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "4", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "11", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 9, stk. 3", "1", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 9, stk. 3", "11", 0⟩, ⟨"§ 9, stk. 3", "12", 0⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "4", 2⟩, ⟨"§ 13, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240133705
