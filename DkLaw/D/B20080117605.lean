import DkLaw.Basic

namespace DkLaw.D.B20080117605
open DkLaw

def law : Law :=
  ⟨"B20080117605", "/eli/lta/2008/1176", "BEKH",
   "Bekendtgørelse om ansættelsesvilkår for tjenestemandslignende ansatte ved professionshøjskoler for videregående uddannelser m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 7, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 8, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 11, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 3, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 3, []⟩ .leaf))) "34" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 10", "24", 0⟩, ⟨"§ 10", "25", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 4", "16", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 19", "24", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "19", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 7", "20", 1⟩, ⟨"§ 20, stk. 7", "20", 2⟩, ⟨"§ 20, stk. 7", "20", 3⟩, ⟨"§ 21, stk. 1", "20", 6⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 3", "20", 6⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 2", "28", 2⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 11", "13", 6⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 2", "33", 2⟩, ⟨"§ 28, stk. 2", "23", 1⟩, ⟨"§ 28, stk. 2", "14", 0⟩, ⟨"§ 28, stk. 2", "11", 2⟩, ⟨"§ 28, stk. 3", "23", 3⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 32", "29", 0⟩, ⟨"§ 32", "31", 0⟩, ⟨"§ 35, stk. 2", "22", 2⟩, ⟨"§ 35, stk. 3", "27", 0⟩, ⟨"§ 35, stk. 3", "29", 4⟩, ⟨"§ 35, stk. 3", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10", "§ 25", "missing_para"⟩, ⟨"§ 35, stk. 3", "§ 29, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080117605
