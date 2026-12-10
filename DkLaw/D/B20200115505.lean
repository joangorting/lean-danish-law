import DkLaw.Basic

namespace DkLaw.D.B20200115505
open DkLaw

def law : Law :=
  ⟨"B20200115505", "/eli/lta/2020/1155", "BEKH",
   "Bekendtgørelse om reklamer og sponsorering m.v. af programmer i radio, fjernsyn og on demand audiovisuelle medietjenester samt indgåelse af partnerskaber", "Reklamebekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 5, []⟩ .leaf) "26" ⟨"active", 5, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)))) "28" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 3, []⟩ (.node .leaf "31" ⟨"active", 2, []⟩ .leaf)) "32" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 2, []⟩ .leaf) "39" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "40" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "38", 0⟩, ⟨"§ 1, stk. 3", "39", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 25, stk. 3", "24", 0⟩, ⟨"§ 25, stk. 3", "26", 0⟩, ⟨"§ 25, stk. 3", "30", 0⟩, ⟨"§ 25, stk. 4", "33", 0⟩, ⟨"§ 25, stk. 4", "35", 0⟩, ⟨"§ 25, stk. 5", "24", 0⟩, ⟨"§ 25, stk. 5", "26", 0⟩, ⟨"§ 25, stk. 5", "30", 0⟩, ⟨"§ 25, stk. 5", "25", 3⟩, ⟨"§ 27, stk. 1", "2", 4⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 29, stk. 2", "11", 0⟩, ⟨"§ 30, stk. 2", "11", 0⟩, ⟨"§ 31, stk. 1", "32", 0⟩, ⟨"§ 32, stk. 1", "31", 1⟩, ⟨"§ 32, stk. 1", "3", 2⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 32, stk. 3", "32", 1⟩, ⟨"§ 32, stk. 3", "32", 2⟩, ⟨"§ 32, stk. 5", "31", 1⟩, ⟨"§ 33, stk. 1", "31", 1⟩, ⟨"§ 34", "33", 1⟩, ⟨"§ 34", "24", 0⟩, ⟨"§ 34", "30", 0⟩, ⟨"§ 34", "32", 2⟩, ⟨"§ 34", "32", 3⟩, ⟨"§ 35", "33", 2⟩, ⟨"§ 35", "32", 1⟩, ⟨"§ 35", "32", 2⟩, ⟨"§ 35", "32", 3⟩, ⟨"§ 35", "32", 4⟩, ⟨"§ 39, stk. 1", "37", 3⟩, ⟨"§ 39, stk. 1", "37", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200115505
