import DkLaw.Basic

namespace DkLaw.D.B20200094305
open DkLaw

def law : Law :=
  ⟨"B20200094305", "/eli/lta/2020/943", "BEKH",
   "Bekendtgørelse om tilskud til sammenhængende arealer i og i tilknytning til Natura 2000-områder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "9", 2⟩, ⟨"§ 2, stk. 2", "5", 2⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 6", "5", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 3", "1", 1⟩, ⟨"§ 7, stk. 4", "1", 1⟩, ⟨"§ 7, stk. 6", "9", 0⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 4", "5", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 16", "4", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18", "5", 2⟩, ⟨"§ 18", "6", 0⟩, ⟨"§ 19, stk. 1", "5", 2⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200094305
