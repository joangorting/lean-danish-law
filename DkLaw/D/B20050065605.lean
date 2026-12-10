import DkLaw.Basic

namespace DkLaw.D.B20050065605
open DkLaw

def law : Law :=
  ⟨"B20050065605", "/eli/lta/2005/656", "BEKH",
   "Bekendtgørelse om revision af den kommunale og regionale inddeling og om forpligtende kommunale samarbejder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "6", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 1", "8", 0⟩, ⟨"§ 1", "3", 0⟩, ⟨"§ 1", "4", 0⟩, ⟨"§ 1", "9", 0⟩, ⟨"§ 1", "10", 0⟩, ⟨"§ 1", "11", 0⟩, ⟨"§ 1", "5", 0⟩, ⟨"§ 1", "12", 0⟩, ⟨"§ 1", "13", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 2", "missing_para"⟩, ⟨"§ 1", "§ 6", "missing_para"⟩, ⟨"§ 1", "§ 3", "missing_para"⟩, ⟨"§ 1", "§ 4", "missing_para"⟩, ⟨"§ 1", "§ 5", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 2", "missing_para"⟩, ⟨"§ 8, stk. 1", "§ 2", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 4", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 10, stk. 1", "§ 4", "missing_para"⟩, ⟨"§ 11, stk. 1", "§ 4", "missing_para"⟩, ⟨"§ 12, stk. 1", "§ 5", "missing_para"⟩, ⟨"§ 13, stk. 1", "§ 6", "missing_para"⟩, ⟨"§ 13, stk. 2", "§ 1, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050065605
