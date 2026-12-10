import DkLaw.Basic

namespace DkLaw.D.B20180062305
open DkLaw

def law : Law :=
  ⟨"B20180062305", "/eli/lta/2018/623", "BEKH",
   "Bekendtgørelse for Grønland om anmeldelse, registrering, gebyr samt offentliggørelse m.v. i Erhvervsstyrelsen", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 6, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 7, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 10, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)))) "27" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 3, []⟩ .leaf))) "36" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "39" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 2", "29", 0⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 14, stk. 5", "10", 3⟩, ⟨"§ 14, stk. 5", "10", 4⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 14, stk. 6", "14", 5⟩, ⟨"§ 15, stk. 1", "16", 5⟩, ⟨"§ 16, stk. 1", "16", 2⟩, ⟨"§ 16, stk. 1", "16", 3⟩, ⟨"§ 16, stk. 5", "15", 1⟩, ⟨"§ 17, stk. 3", "16", 5⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18, stk. 3", "16", 4⟩, ⟨"§ 18, stk. 5", "18", 7⟩, ⟨"§ 18, stk. 8", "15", 1⟩, ⟨"§ 18, stk. 8", "16", 5⟩, ⟨"§ 21, stk. 3", "16", 5⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 26, stk. 4", "16", 5⟩, ⟨"§ 26, stk. 4", "26", 1⟩, ⟨"§ 27, stk. 1", "26", 1⟩, ⟨"§ 27, stk. 2", "26", 3⟩, ⟨"§ 27, stk. 3", "16", 5⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 3", "16", 5⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 29, stk. 1", "18", 2⟩, ⟨"§ 33, stk. 1", "26", 1⟩, ⟨"§ 33, stk. 2", "16", 5⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 35, stk. 3", "16", 5⟩, ⟨"§ 35, stk. 3", "35", 1⟩, ⟨"§ 36, stk. 1", "18", 2⟩, ⟨"§ 38, stk. 1", "3", 0⟩, ⟨"§ 38, stk. 1", "5", 0⟩, ⟨"§ 38, stk. 1", "7", 0⟩, ⟨"§ 38, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180062305
