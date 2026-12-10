import DkLaw.Basic

namespace DkLaw.D.B20200028005
open DkLaw

def law : Law :=
  ⟨"B20200028005", "/eli/lta/2020/280", "BEKH",
   "Bekendtgørelse om administration og revision af produktionsafgiftsfonde m.v. inden for fiskeriområdet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "23", 0⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 5", "3", 3⟩, ⟨"§ 12, stk. 3", "9", 6⟩, ⟨"§ 17, stk. 3", "24", 0⟩, ⟨"§ 17, stk. 4", "20", 1⟩, ⟨"§ 18", "17", 2⟩, ⟨"§ 18", "17", 3⟩, ⟨"§ 19, stk. 2", "18", 0⟩, ⟨"§ 19, stk. 3", "24", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 22, stk. 1", "17", 2⟩, ⟨"§ 22, stk. 1", "17", 3⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 24, stk. 2", "17", 2⟩, ⟨"§ 24, stk. 2", "17", 3⟩, ⟨"§ 24, stk. 2", "17", 5⟩, ⟨"§ 24, stk. 2", "19", 2⟩, ⟨"§ 24, stk. 2", "19", 3⟩, ⟨"§ 24, stk. 2", "20", 0⟩, ⟨"§ 24, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 2", "23", 2⟩, ⟨"§ 24, stk. 2", "23", 3⟩, ⟨"§ 24, stk. 2", "24", 0⟩, ⟨"§ 24, stk. 5", "24", 4⟩, ⟨"§ 25, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 24, stk. 2", "§ 23, stk. 2", "stk_out_of_range"⟩, ⟨"§ 24, stk. 2", "§ 23, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200028005
