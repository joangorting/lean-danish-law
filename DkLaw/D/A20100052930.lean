import DkLaw.Basic

namespace DkLaw.D.A20100052930
open DkLaw

def law : Law :=
  ⟨"A20100052930", "/eli/lta/2010/529", "LOVH",
   "Lov om Naviair", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "5", 3⟩, ⟨"§ 4, stk. 2", "14", 2⟩, ⟨"§ 11, stk. 4", "11", 5⟩, ⟨"§ 11, stk. 4", "11", 6⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 11, stk. 7", "11", 5⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 13, stk. 2", "16", 0⟩, ⟨"§ 13, stk. 2", "21", 0⟩, ⟨"§ 14, stk. 1", "4", 2⟩, ⟨"§ 15", "7", 2⟩, ⟨"§ 17", "7", 1⟩, ⟨"§ 18", "15 c", 0⟩, ⟨"§ 19", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18", "§ 15 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20100052930
