import DkLaw.Basic

namespace DkLaw.D.B20190106605
open DkLaw

def law : Law :=
  ⟨"B20190106605", "/eli/lta/2019/1066", "BEKH",
   "Bekendtgørelse om tilskud m.v. til folkehøjskoler", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 2, []⟩ .leaf)))) "29" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 4, []⟩ (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 3, []⟩ .leaf)) "34" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 5, []⟩ .leaf) "36" ⟨"active", 6, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node .leaf "38" ⟨"active", 4, []⟩ .leaf))) "39" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node .leaf "42" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 8, stk. 1", "11", 0⟩, ⟨"§ 8, stk. 1", "13", 0⟩, ⟨"§ 9, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 2", "12", 3⟩, ⟨"§ 12, stk. 4", "19", 0⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 21, stk. 4", "29", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "12", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 27, stk. 2", "26", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 31, stk. 3", "32", 0⟩, ⟨"§ 32", "22", 0⟩, ⟨"§ 32", "25", 0⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 35, stk. 2", "34", 0⟩, ⟨"§ 42, stk. 3", "36", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190106605
