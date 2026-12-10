import DkLaw.Basic

namespace DkLaw.D.B20190006505
open DkLaw

def law : Law :=
  ⟨"B20190006505", "/eli/lta/2019/65", "BEKH",
   "Bekendtgørelse om behandling af forbrugerklager i Nævnenes Hus samt Forbrugerklagenævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 10, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 7, []⟩ (.node .leaf "19" ⟨"active", 5, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 6, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 4, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 3", "9", 0⟩, ⟨"§ 12, stk. 5", "26", 0⟩, ⟨"§ 12, stk. 6", "27", 1⟩, ⟨"§ 19, stk. 2", "18", 2⟩, ⟨"§ 19, stk. 2", "18", 3⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 5", "20", 3⟩, ⟨"§ 22", "18", 0⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 24, stk. 2", "12", 7⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 29, stk. 1", "27", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190006505
