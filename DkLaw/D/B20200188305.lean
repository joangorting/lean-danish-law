import DkLaw.Basic

namespace DkLaw.D.B20200188305
open DkLaw

def law : Law :=
  ⟨"B20200188305", "/eli/lta/2020/1883", "BEKH",
   "Bekendtgørelse om den samlede danske nummerplan", "Nummerbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 6, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 11, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 11, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 3, stk. 1", "3", 5⟩, ⟨"§ 3, stk. 1", "3", 6⟩, ⟨"§ 3, stk. 1", "3", 7⟩, ⟨"§ 3, stk. 1", "3", 8⟩, ⟨"§ 3, stk. 1", "3", 9⟩, ⟨"§ 3, stk. 1", "3", 10⟩, ⟨"§ 3, stk. 1", "3", 11⟩, ⟨"§ 3, stk. 8", "14", 0⟩, ⟨"§ 3, stk. 10", "3", 9⟩, ⟨"§ 3, stk. 11", "3", 9⟩, ⟨"§ 4, stk. 3", "7", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "19", 0⟩, ⟨"§ 5, stk. 1", "21", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "16", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 18", "22", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 23, stk. 1", "11", 2⟩, ⟨"§ 23, stk. 4", "24", 2⟩, ⟨"§ 23, stk. 4", "24", 3⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 24, stk. 2", "23", 3⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 31, stk. 2", "22", 2⟩, ⟨"§ 31, stk. 3", "22", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200188305
