import DkLaw.Basic

namespace DkLaw.D.B20150103805
open DkLaw

def law : Law :=
  ⟨"B20150103805", "/eli/lta/2015/1038", "BEKH",
   "Bekendtgørelse om refinansiering af rentetilpasningslån", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 1", "7", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "32", 6⟩, ⟨"§ 8", "3", 1⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "5", 1⟩, ⟨"§ 8", "5", 2⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 32", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150103805
