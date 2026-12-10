import DkLaw.Basic

namespace DkLaw.D.A20160062030
open DkLaw

def law : Law :=
  ⟨"A20160062030", "/eli/lta/2016/620", "LOVH",
   "Lov om kliniske forsøg med lægemidler", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ (.node .leaf "28" ⟨"active", 2, []⟩ .leaf)))) "29" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 4, []⟩ (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf)) "34" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node .leaf "38" ⟨"active", 1, []⟩ .leaf))) "39" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node .leaf "42" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 11, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 10", "7", 4⟩, ⟨"§ 8, stk. 1", "7", 6⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 3", "20", 1⟩, ⟨"§ 19, stk. 3", "20", 2⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 1", "19", 2⟩, ⟨"§ 20, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 2", "19", 2⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 31, stk. 4", "29", 1⟩, ⟨"§ 31, stk. 4", "31", 1⟩, ⟨"§ 31, stk. 4", "31", 2⟩, ⟨"§ 31, stk. 4", "31", 3⟩, ⟨"§ 34, stk. 3", "34", 1⟩, ⟨"§ 34, stk. 4", "34", 1⟩, ⟨"§ 35", "22", 0⟩, ⟨"§ 35", "27", 1⟩, ⟨"§ 35", "19", 1⟩, ⟨"§ 35", "20", 2⟩, ⟨"§ 35", "21", 0⟩, ⟨"§ 35", "31", 1⟩, ⟨"§ 35", "34", 4⟩, ⟨"§ 35", "20", 1⟩, ⟨"§ 35", "31", 3⟩, ⟨"§ 36, stk. 2", "37", 0⟩, ⟨"§ 36, stk. 2", "38", 0⟩, ⟨"§ 36, stk. 2", "40", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160062030
