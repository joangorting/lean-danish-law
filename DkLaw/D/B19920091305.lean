import DkLaw.Basic

namespace DkLaw.D.B19920091305
open DkLaw

def law : Law :=
  ⟨"B19920091305", "/eli/lta/1992/913", "BEKH",
   "Bekendtgørelse om ansættelsesvilkår for tjenestemandslignende ansatte ved godkendte maskinmester- og værkstedsskoler", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 9, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)))) "3" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 10, []⟩ .leaf) "32" ⟨"active", 3, []⟩ (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 2, []⟩ .leaf)) "35" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 2, []⟩ (.node .leaf "39" ⟨"active", 2, []⟩ .leaf))) "4" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 3, []⟩ (.node (.node .leaf "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 9, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 16", "33", 0⟩, ⟨"§ 16", "34", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 20, stk. 4", "22", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 25", "33", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "25", 0⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 5", "26", 1⟩, ⟨"§ 26, stk. 5", "26", 2⟩, ⟨"§ 26, stk. 5", "26", 3⟩, ⟨"§ 28", "26", 5⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 29, stk. 1", "27", 0⟩, ⟨"§ 29, stk. 1", "18", 0⟩, ⟨"§ 29, stk. 1", "20", 0⟩, ⟨"§ 29, stk. 2", "27", 0⟩, ⟨"§ 31, stk. 1", "33", 0⟩, ⟨"§ 31, stk. 10", "19", 6⟩, ⟨"§ 32, stk. 3", "29", 2⟩, ⟨"§ 32, stk. 3", "30", 0⟩, ⟨"§ 32, stk. 3", "31", 0⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 34, stk. 1", "11", 0⟩, ⟨"§ 34, stk. 2", "34", 1⟩, ⟨"§ 35, stk. 2", "35", 1⟩, ⟨"§ 36, stk. 3", "38", 2⟩, ⟨"§ 40", "39", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19920091305
