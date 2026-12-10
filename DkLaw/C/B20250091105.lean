import DkLaw.Basic
import DkLaw.D.A20190077929
import DkLaw.D.A20190078029
import DkLaw.D.A20190078629
import DkLaw.D.A20190078729
import DkLaw.D.A20240039129
import DkLaw.D.A20240039629
import DkLaw.D.A20240069129
import DkLaw.D.A20260038329

namespace DkLaw.C.B20250091105
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077929", "30", 0⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20190078029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078029", "27", 0⟩]
def expectedExtFaults_A20190078029_0 : List ParaFault := []
theorem ext_verified_A20190078029_0 : checkExtParaRefsTo DkLaw.D.A20190078029.law extRefs_A20190078029_0 = expectedExtFaults_A20190078029_0 := by decide +kernel

def extRefs_A20190078629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078629", "29", 0⟩]
def expectedExtFaults_A20190078629_0 : List ParaFault := []
theorem ext_verified_A20190078629_0 : checkExtParaRefsTo DkLaw.D.A20190078629.law extRefs_A20190078629_0 = expectedExtFaults_A20190078629_0 := by decide +kernel

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078729", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20190078729", "15", 0⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := []
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039129", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20240039129", "34", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "32", 2⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240069129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20240069129", "24", 0⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "6", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 6⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.B20250091105
