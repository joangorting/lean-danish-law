import DkLaw.Basic
import DkLaw.D.A20150052430
import DkLaw.D.A20220138730
import DkLaw.D.A20260046529

namespace DkLaw.C.B20230136305
open DkLaw

def extRefs_A20150052430_0 : List ExtParaRef := [⟨"§ 23", "A20150052430", "16", 1⟩, ⟨"§ 23", "A20150052430", "16", 2⟩, ⟨"§ 23", "A20150052430", "13", 2⟩, ⟨"§ 23", "A20150052430", "20", 1⟩]
def expectedExtFaults_A20150052430_0 : List ParaFault := []
theorem ext_verified_A20150052430_0 : checkExtParaRefsTo DkLaw.D.A20150052430.law extRefs_A20150052430_0 = expectedExtFaults_A20150052430_0 := by decide +kernel

def extRefs_A20220138730_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20220138730", "5", 0⟩, ⟨"§ 7, stk. 3", "A20220138730", "7", 0⟩, ⟨"§ 7, stk. 3", "A20220138730", "9", 0⟩, ⟨"§ 7, stk. 3", "A20220138730", "13", 0⟩, ⟨"§ 7, stk. 3", "A20220138730", "15", 0⟩, ⟨"§ 7, stk. 3", "A20220138730", "17", 0⟩, ⟨"§ 9, stk. 1", "A20220138730", "4", 7⟩, ⟨"§ 14, stk. 1", "A20220138730", "13", 1⟩, ⟨"§ 14, stk. 1", "A20220138730", "15", 1⟩, ⟨"§ 14, stk. 1", "A20220138730", "17", 1⟩, ⟨"§ 19, stk. 1", "A20220138730", "13", 0⟩, ⟨"§ 19, stk. 1", "A20220138730", "15", 0⟩, ⟨"§ 19, stk. 1", "A20220138730", "17", 0⟩, ⟨"§ 21, stk. 2", "A20220138730", "23", 0⟩, ⟨"§ 23", "A20220138730", "3", 0⟩, ⟨"§ 23", "A20220138730", "5", 0⟩, ⟨"§ 23", "A20220138730", "7", 0⟩, ⟨"§ 23", "A20220138730", "9", 0⟩, ⟨"§ 24, stk. 1", "A20220138730", "2", 0⟩, ⟨"§ 24, stk. 1", "A20220138730", "2", 2⟩, ⟨"§ 24, stk. 2", "A20220138730", "2", 0⟩, ⟨"§ 24, stk. 2", "A20220138730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20220138730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20220138730", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20220138730", "4", 7⟩, ⟨"Indledning (hjemmel)", "A20220138730", "4", 10⟩, ⟨"Indledning (hjemmel)", "A20220138730", "4", 11⟩, ⟨"Indledning (hjemmel)", "A20220138730", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20220138730", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20220138730", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20220138730", "22", 0⟩]
def expectedExtFaults_A20220138730_0 : List ParaFault := []
theorem ext_verified_A20220138730_0 : checkExtParaRefsTo DkLaw.D.A20220138730.law extRefs_A20220138730_0 = expectedExtFaults_A20220138730_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2", "A20260046529", "20", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20230136305
