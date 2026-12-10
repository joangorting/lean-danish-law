import DkLaw.Basic

namespace DkLaw.D.B20200044005
open DkLaw

def law : Law :=
  ⟨"B20200044005", "/eli/lta/2020/440", "BEKH",
   "Bekendtgørelse om ordblindeundervisning for voksne", "OBU-bekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 9, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 4, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 4, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "18", 0⟩, ⟨"§ 2", "20", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 3", "17", 0⟩, ⟨"§ 15, stk. 3", "14", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 3", "16", 0⟩, ⟨"§ 16, stk. 1", "10", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 9", "18", 1⟩, ⟨"§ 32, stk. 4", "32", 2⟩, ⟨"§ 34, stk. 1", "34", 2⟩, ⟨"§ 34, stk. 2", "34", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200044005
