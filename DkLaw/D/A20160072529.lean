import DkLaw.Basic

namespace DkLaw.D.A20160072529
open DkLaw

def law : Law :=
  ⟨"A20160072529", "/eli/lta/2016/725", "LBKH",
   "Bekendtgørelse af lov om Sydslesvigudvalget og visse tilskudsordninger for det danske mindretal i Sydslesvig", "Sydslesvigloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 1", "12", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "15", 2⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 2", "2", 2⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 13, stk. 2", "2", 1⟩, ⟨"§ 14, stk. 1", "11", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 18, stk. 1", "12", 1⟩, ⟨"§ 18, stk. 2", "14", 1⟩, ⟨"§ 18, stk. 3", "15", 1⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 18, stk. 5", "18", 2⟩, ⟨"§ 18, stk. 5", "18", 3⟩, ⟨"§ 20, stk. 1", "18", 5⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 2", "18", 5⟩, ⟨"§ 20, stk. 2", "12", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "13", 0⟩, ⟨"§ 20, stk. 5", "20", 2⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 3⟩, ⟨"§ 22, stk. 4", "11", 1⟩, ⟨"§ 22, stk. 4", "2", 1⟩, ⟨"§ 22, stk. 5", "11", 1⟩, ⟨"§ 22, stk. 5", "2", 1⟩, ⟨"§ 22, stk. 6", "11", 1⟩, ⟨"§ 22, stk. 6", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160072529
