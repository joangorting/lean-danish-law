import DkLaw.Basic

namespace DkLaw.D.B20190043805
open DkLaw

def law : Law :=
  ⟨"B20190043805", "/eli/lta/2019/438", "BEKH",
   "Bekendtgørelse om udøvelse af erhverv som beskikket bygningssagkyndig på baggrund af udenlandske erhvervsmæssige kvalifikationer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 12", "7", 1⟩, ⟨"§ 13, stk. 1", "7", 2⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190043805
