import DkLaw.Basic

namespace DkLaw.D.B20150136905
open DkLaw

def law : Law :=
  ⟨"B20150136905", "/eli/lta/2015/1369", "BEKH",
   "Bekendtgørelse om markedsføring og mærkning af flygtige organiske forbindelser i visse malinger og lakker samt produkter til autoreparationslakering", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150136905
