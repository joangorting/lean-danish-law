import DkLaw.Basic

namespace DkLaw.D.B20100016705
open DkLaw

def law : Law :=
  ⟨"B20100016705", "/eli/lta/2010/167", "BEKH",
   "Bekendtgørelse for Færøerne om filialer af investeringsselskaber, der er meddelt tilladelse i et land uden for Den Europæiske Union, som Fællesskabet ikke har indgået aftale med på det finansielle omr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "14", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 11", "5", 1⟩, ⟨"§ 11", "7", 2⟩, ⟨"§ 11", "8", 2⟩, ⟨"§ 18", "9", 1⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 18", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11", "§ 7, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100016705
