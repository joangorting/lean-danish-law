import DkLaw.Basic

namespace DkLaw.D.B20180134905
open DkLaw

def law : Law :=
  ⟨"B20180134905", "/eli/lta/2018/1349", "BEKH",
   "Bekendtgørelse om uddannelsen til professionsbachelor som skibsfører", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 2", "1", 3⟩, ⟨"§ 13, stk. 2", "4", 4⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 22, stk. 4", "10", 0⟩, ⟨"§ 22, stk. 4", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 2", "§ 4, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180134905
