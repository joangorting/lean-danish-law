import DkLaw.Basic
import DkLaw.D.A20150187130
import DkLaw.D.A20160117829
import DkLaw.D.B20190139905

namespace DkLaw.C.B20230169305
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20150187130", "2", 0⟩, ⟨"§ 27, stk. 1", "A20150187130", "2", 0⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160117829", "15 b", 0⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_B20190139905_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20190139905", "16", 0⟩, ⟨"§ 1, stk. 1", "B20190139905", "17", 0⟩, ⟨"§ 1, stk. 1", "B20190139905", "20", 0⟩, ⟨"§ 1, stk. 1", "B20190139905", "21", 0⟩, ⟨"§ 1, stk. 1", "B20190139905", "489", 6⟩, ⟨"§ 1, stk. 1", "B20190139905", "493", 3⟩, ⟨"§ 1, stk. 1", "B20190139905", "493", 5⟩]
def expectedExtFaults_B20190139905_0 : List ParaFault := [⟨"§ 1, stk. 1", "B20190139905 § 489, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_B20190139905_0 : checkExtParaRefsTo DkLaw.D.B20190139905.law extRefs_B20190139905_0 = expectedExtFaults_B20190139905_0 := by decide +kernel

end DkLaw.C.B20230169305
