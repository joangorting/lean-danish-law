import DkLaw.Basic

namespace DkLaw.D.B20210108705
open DkLaw

def law : Law :=
  ⟨"B20210108705", "/eli/lta/2021/1087", "BEKH",
   "Bekendtgørelse om en midlertidig kompensationsordning for freelancere mv. ramt af én eller flere COVID-19-relaterede restriktioner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 9, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 2", "4", 6⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 1, stk. 3", "4", 6⟩, ⟨"§ 1, stk. 3", "1", 3⟩, ⟨"§ 1, stk. 4", "4", 6⟩, ⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 2", "2", 0⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 2", "1", 4⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 2", "4", 6⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 4", "4", 6⟩, ⟨"§ 4, stk. 6", "1", 3⟩, ⟨"§ 4, stk. 6", "1", 5⟩, ⟨"§ 4, stk. 6", "1", 4⟩, ⟨"§ 4, stk. 7", "2", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 4", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 3", "4", 3⟩, ⟨"§ 9, stk. 3", "4", 4⟩, ⟨"§ 9, stk. 4", "1", 3⟩, ⟨"§ 9, stk. 5", "2", 0⟩, ⟨"§ 9, stk. 9", "20", 0⟩, ⟨"§ 9, stk. 9", "9", 2⟩, ⟨"§ 9, stk. 9", "9", 3⟩, ⟨"§ 9, stk. 9", "9", 4⟩, ⟨"§ 9, stk. 9", "9", 5⟩, ⟨"§ 9, stk. 9", "9", 6⟩, ⟨"§ 9, stk. 9", "9", 7⟩, ⟨"§ 9, stk. 9", "9", 8⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 11, stk. 1", "10", 6⟩, ⟨"§ 11, stk. 2", "7", 2⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "19", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "4", 6⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "5", 4⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 6", "§ 1, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210108705
