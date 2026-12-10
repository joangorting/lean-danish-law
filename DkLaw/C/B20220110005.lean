import DkLaw.Basic
import DkLaw.D.A20260036429
import DkLaw.D.A20260038129
import DkLaw.D.A20260038329
import DkLaw.D.A20260042029
import DkLaw.D.A20260044029
import DkLaw.D.A20260062429
import DkLaw.D.A20260087029

namespace DkLaw.C.B20220110005
open DkLaw

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036429", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20260036429", "11", 4⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038129", "4", 1⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "2", 10⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260042029", "36", 5⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "1", 4⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260062429", "21", 7⟩, ⟨"Indledning (hjemmel)", "A20260062429", "28", 5⟩, ⟨"Indledning (hjemmel)", "A20260062429", "52", 0⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260087029", "14", 7⟩, ⟨"Indledning (hjemmel)", "A20260087029", "19 f", 3⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20220110005
