import DkLaw.Basic
import DkLaw.D.A20190077929
import DkLaw.D.A20190078029
import DkLaw.D.A20190078629
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029

namespace DkLaw.C.B20100172105
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077929", "36", 4⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20190078029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078029", "32", 4⟩]
def expectedExtFaults_A20190078029_0 : List ParaFault := []
theorem ext_verified_A20190078029_0 : checkExtParaRefsTo DkLaw.D.A20190078029.law extRefs_A20190078029_0 = expectedExtFaults_A20190078029_0 := by decide +kernel

def extRefs_A20190078629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078629", "34", 4⟩]
def expectedExtFaults_A20190078629_0 : List ParaFault := []
theorem ext_verified_A20190078629_0 : checkExtParaRefsTo DkLaw.D.A20190078629.law extRefs_A20190078629_0 = expectedExtFaults_A20190078629_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "42", 4⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "26", 4⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20100172105
