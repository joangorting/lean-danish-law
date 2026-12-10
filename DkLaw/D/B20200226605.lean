import DkLaw.Basic

namespace DkLaw.D.B20200226605
open DkLaw

def law : Law :=
  ⟨"B20200226605", "/eli/lta/2020/2266", "BEKH",
   "Bekendtgørelse om Arbejdsmiljøforskningsfonden", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 4, []⟩ (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 4, []⟩ .leaf)))) "24" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 19, stk. 3", "25", 0⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 20, stk. 1", "5", 2⟩, ⟨"§ 22, stk. 2", "16", 3⟩, ⟨"§ 23, stk. 2", "26", 1⟩, ⟨"§ 23, stk. 3", "16", 4⟩, ⟨"§ 24, stk. 2", "22", 0⟩, ⟨"§ 24, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 3", "20", 0⟩, ⟨"§ 24, stk. 3", "21", 0⟩, ⟨"§ 26, stk. 1", "23", 2⟩, ⟨"§ 31, stk. 2", "19", 4⟩, ⟨"§ 31, stk. 2", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200226605
