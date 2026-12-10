import DkLaw.Basic

namespace DkLaw.D.B20150149105
open DkLaw

def law : Law :=
  ⟨"B20150149105", "/eli/lta/2015/1491", "BEKH",
   "Bekendtgørelse om anlæg og aktiviteter, hvor der bruges organiske opløsningsmidler", "VOC-bekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "11", 0⟩, ⟨"§ 4", "12", 0⟩, ⟨"§ 4", "14", 0⟩, ⟨"§ 4", "22", 0⟩, ⟨"§ 4", "26", 0⟩, ⟨"§ 4", "12", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "13", 0⟩, ⟨"§ 5, stk. 1", "18", 0⟩, ⟨"§ 5, stk. 1", "21", 0⟩, ⟨"§ 5, stk. 1", "27", 0⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 1", "12", 0⟩, ⟨"§ 6, stk. 1", "14", 0⟩, ⟨"§ 6, stk. 1", "15", 0⟩, ⟨"§ 6, stk. 1", "22", 0⟩, ⟨"§ 6, stk. 1", "26", 0⟩, ⟨"§ 6, stk. 2", "13", 0⟩, ⟨"§ 6, stk. 2", "18", 0⟩, ⟨"§ 6, stk. 2", "21", 0⟩, ⟨"§ 6, stk. 2", "27", 0⟩, ⟨"§ 8", "11", 0⟩, ⟨"§ 8", "12", 0⟩, ⟨"§ 8", "14", 0⟩, ⟨"§ 8", "22", 0⟩, ⟨"§ 8", "26", 0⟩, ⟨"§ 8", "12", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "13", 0⟩, ⟨"§ 9, stk. 1", "18", 0⟩, ⟨"§ 9, stk. 1", "21", 0⟩, ⟨"§ 9, stk. 1", "27", 0⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 1", "14", 0⟩, ⟨"§ 10, stk. 1", "15", 0⟩, ⟨"§ 10, stk. 1", "22", 0⟩, ⟨"§ 10, stk. 1", "26", 0⟩, ⟨"§ 10, stk. 2", "13", 0⟩, ⟨"§ 10, stk. 2", "18", 0⟩, ⟨"§ 10, stk. 2", "21", 0⟩, ⟨"§ 10, stk. 2", "27", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13", "23", 0⟩, ⟨"§ 13", "24", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 16, stk. 2", "41", 1⟩, ⟨"§ 16, stk. 2", "42", 2⟩, ⟨"§ 17, stk. 2", "41", 1⟩, ⟨"§ 17, stk. 2", "42", 2⟩, ⟨"§ 26, stk. 1", "22", 0⟩, ⟨"§ 26, stk. 1", "23", 0⟩, ⟨"§ 26, stk. 1", "24", 0⟩, ⟨"§ 26, stk. 2", "25", 0⟩, ⟨"§ 28", "16", 0⟩, ⟨"§ 28", "17", 0⟩, ⟨"§ 29", "16", 0⟩, ⟨"§ 29", "17", 0⟩, ⟨"§ 31, stk. 1", "7", 0⟩, ⟨"§ 31, stk. 1", "28", 0⟩, ⟨"§ 31, stk. 2", "31", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 16, stk. 2", "§ 41", "missing_para"⟩, ⟨"§ 16, stk. 2", "§ 42", "missing_para"⟩, ⟨"§ 17, stk. 2", "§ 41", "missing_para"⟩, ⟨"§ 17, stk. 2", "§ 42", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150149105
