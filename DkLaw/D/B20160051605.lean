import DkLaw.Basic

namespace DkLaw.D.B20160051605
open DkLaw

def law : Law :=
  ⟨"B20160051605", "/eli/lta/2016/516", "BEKH",
   "Bekendtgørelse om forbud mod udførelse, salg og markedsføring af visse former for chiptuning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "5", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 3⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160051605
