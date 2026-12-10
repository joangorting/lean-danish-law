import DkLaw.Basic

namespace DkLaw.D.B20150120405
open DkLaw

def law : Law :=
  ⟨"B20150120405", "/eli/lta/2015/1204", "BEKH",
   "Bekendtgørelse om visse aspekter i forbindelse med tilrettelæggelsen af arbejdstiden i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "4", 2⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 1", "14", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 3⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 13, stk. 1", "16", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "8", 1⟩, ⟨"§ 14, stk. 2", "17", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 2", "7", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "7", 1⟩, ⟨"§ 19, stk. 1", "8", 1⟩, ⟨"§ 19, stk. 1", "9", 1⟩, ⟨"§ 19, stk. 1", "9", 3⟩, ⟨"§ 19, stk. 1", "9", 4⟩, ⟨"§ 19, stk. 1", "10", 1⟩, ⟨"§ 19, stk. 1", "10", 3⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 1", "15", 3⟩, ⟨"§ 19, stk. 1", "15", 4⟩, ⟨"§ 19, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150120405
