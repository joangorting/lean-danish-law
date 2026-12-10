import DkLaw.Basic

namespace DkLaw.D.B20190047805
open DkLaw

def law : Law :=
  ⟨"B20190047805", "/eli/lta/2019/478", "BEKH",
   "Bekendtgørelse om institutioner for forberedende grunduddannelse m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 7, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)))) "3" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 3, []⟩ (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 3, []⟩ .leaf)) "35" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf))) "40" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ (.node (.node .leaf "44" ⟨"active", 2, []⟩ .leaf) "45" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 12, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13", "12", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 18, stk. 1", "1", 0⟩, ⟨"§ 18, stk. 2", "16", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 22, stk. 4", "27", 3⟩, ⟨"§ 44, stk. 2", "1", 1⟩, ⟨"§ 44, stk. 2", "1", 2⟩, ⟨"§ 45, stk. 1", "1", 1⟩, ⟨"§ 45, stk. 3", "1", 2⟩, ⟨"§ 45, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190047805
