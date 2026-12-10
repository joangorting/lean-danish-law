import DkLaw.Basic

namespace DkLaw.D.B20210251805
open DkLaw

def law : Law :=
  ⟨"B20210251805", "/eli/lta/2021/2518", "BEKH",
   "Bekendtgørelse om udbetaling af supplerende ydelse for udsendt personel m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 6, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 1", "11", 3⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 16", "15", 1⟩, ⟨"§ 17, stk. 1", "15", 2⟩, ⟨"§ 17, stk. 1", "15", 3⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 1", "17", 3⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 17, stk. 5", "17", 2⟩, ⟨"§ 17, stk. 5", "17", 3⟩, ⟨"§ 19, stk. 1", "15", 1⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 20, stk. 1", "15", 2⟩, ⟨"§ 20, stk. 1", "15", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210251805
