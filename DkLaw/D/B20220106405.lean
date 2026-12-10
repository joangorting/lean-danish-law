import DkLaw.Basic

namespace DkLaw.D.B20220106405
open DkLaw

def law : Law :=
  ⟨"B20220106405", "/eli/lta/2022/1064", "BEKH",
   "Bekendtgørelse om engangstilskud til etablering af almene boliger på småøerne, i ø-kommuner og Bornholms Regionskommune samt tilskud til nedsættelse af huslejen og godkendelse af overskridelse af maks", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6, stk. 2", "13", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "16", 0⟩, ⟨"§ 12, stk. 1", "1", 1⟩, ⟨"§ 12, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 1", "1", 400⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "4", 1⟩, ⟨"§ 13", "4", 2⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 19", "12", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 21, stk. 1", "12", 1⟩, ⟨"§ 21, stk. 1", "15", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 1", "§ 1, stk. 400", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220106405
