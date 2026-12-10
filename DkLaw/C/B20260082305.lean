import DkLaw.Basic
import DkLaw.D.A20200005329
import DkLaw.D.A20240039129
import DkLaw.D.A20260038329
import DkLaw.D.B20240051805

namespace DkLaw.C.B20260082305
open DkLaw

def extRefs_A20200005329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200005329", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20200005329", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20200005329", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20200005329", "3 a", 2⟩, ⟨"Indledning (hjemmel)", "A20200005329", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20200005329", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20200005329", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20200005329", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20200005329", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200005329", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20200005329", "13", 7⟩, ⟨"Indledning (hjemmel)", "A20200005329", "13", 8⟩, ⟨"Indledning (hjemmel)", "A20200005329", "13", 9⟩, ⟨"Indledning (hjemmel)", "A20200005329", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20200005329", "14 a", 5⟩, ⟨"Indledning (hjemmel)", "A20200005329", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20200005329", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20200005329", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20200005329", "21", 2⟩]
def expectedExtFaults_A20200005329_0 : List ParaFault := []
theorem ext_verified_A20200005329_0 : checkExtParaRefsTo DkLaw.D.A20200005329.law extRefs_A20200005329_0 = expectedExtFaults_A20200005329_0 := by decide +kernel

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20240039129", "5", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260038329", "2", 1⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_B20240051805_0 : List ExtParaRef := [⟨"§ 44, stk. 1", "B20240051805", "16", 0⟩]
def expectedExtFaults_B20240051805_0 : List ParaFault := []
theorem ext_verified_B20240051805_0 : checkExtParaRefsTo DkLaw.D.B20240051805.law extRefs_B20240051805_0 = expectedExtFaults_B20240051805_0 := by decide +kernel

end DkLaw.C.B20260082305
