import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20180021929
import DkLaw.D.A20260046529
import DkLaw.D.B20230169305

namespace DkLaw.C.B20190139905
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20160117829", "2", 1⟩, ⟨"§ 6 c", "A20160117829", "2", 3⟩, ⟨"§ 13, stk. 2", "A20160117829", "22", 0⟩, ⟨"§ 40, stk. 2", "A20160117829", "25 c", 2⟩, ⟨"§ 40, stk. 2", "A20160117829", "25 a", 0⟩, ⟨"§ 564, stk. 2", "A20160117829", "30", 5⟩, ⟨"Indledning (hjemmel)", "A20160117829", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20160117829", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "4 b", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "4 c", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20160117829", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "12", 6⟩, ⟨"Indledning (hjemmel)", "A20160117829", "16 a", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "16 b", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "16 c", 9⟩, ⟨"Indledning (hjemmel)", "A20160117829", "18", 5⟩, ⟨"Indledning (hjemmel)", "A20160117829", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20160117829", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20160117829", "22", 9⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 4⟩, ⟨"Indledning (hjemmel)", "A20160117829", "28", 7⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30 a", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30 c", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20160117829 § 16 c, stk. 9", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20160117829 § 28, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20180021929_0 : List ExtParaRef := [⟨"§ 267 a, stk. 3", "A20180021929", "19", 1⟩, ⟨"§ 278, stk. 3", "A20180021929", "19", 1⟩]
def expectedExtFaults_A20180021929_0 : List ParaFault := []
theorem ext_verified_A20180021929_0 : checkExtParaRefsTo DkLaw.D.A20180021929.law extRefs_A20180021929_0 = expectedExtFaults_A20180021929_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 296", "A20260046529", "295", 0⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := [⟨"§ 296", "A20260046529 § 295", "missing_para"⟩]
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_B20230169305_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "B20230169305", "12", 0⟩, ⟨"§ 17, stk. 1", "B20230169305", "13", 0⟩, ⟨"§ 17, stk. 2", "B20230169305", "14", 0⟩, ⟨"§ 21, stk. 2", "B20230169305", "21", 0⟩]
def expectedExtFaults_B20230169305_0 : List ParaFault := []
theorem ext_verified_B20230169305_0 : checkExtParaRefsTo DkLaw.D.B20230169305.law extRefs_B20230169305_0 = expectedExtFaults_B20230169305_0 := by decide +kernel

end DkLaw.C.B20190139905
