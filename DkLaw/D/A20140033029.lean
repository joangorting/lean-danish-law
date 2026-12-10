import DkLaw.Basic

namespace DkLaw.D.A20140033029
open DkLaw

def law : Law :=
  ⟨"A20140033029", "/eli/lta/2014/330", "LBKH",
   "Bekendtgørelse af lov om bestyrelse og brug af folkekirkens kirker m.m.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"repealed", 0, []⟩ .leaf) "20" ⟨"repealed", 0, []⟩ .leaf))) "21" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"repealed", 0, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "1", 2⟩, ⟨"§ 8, stk. 2", "6", 3⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 19, stk. 2", "10", 0⟩, ⟨"§ 19, stk. 3", "5", 2⟩, ⟨"§ 19, stk. 3", "13", 0⟩, ⟨"§ 19, stk. 3", "14", 0⟩, ⟨"§ 24, stk. 2", "5", 3⟩, ⟨"§ 24, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140033029
